import SceneKit
import UIKit

/// Soft HT SoftMethuselahBeardCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMethuselahBeardCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVsiBlooms(on: root)
        addVsiStems(on: root)
        addVsiLeaves(on: root)
        addVsiBees(on: root)
        addVsiDew(on: root)
        addVsiGrass(on: root)
        addVsiButterfly(on: root)
        addVsiStone(on: root)
        addVsiSoil(on: root)
        addVsiCloth(on: root)
        addVsiBase(on: root)
        addVsiShadow(on: root)
        polishSoftMethuselahBeardCrestMaterials(on: root)
    }

    private static func addVsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMethuselahBeardCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsiStems(on root: SCNNode) {
        if root.childNode(withName: "htVsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMethuselahBeardCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMethuselahBeardCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVsiBees(on root: SCNNode) {
        if root.childNode(withName: "htVsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMethuselahBeardCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsiDew(on root: SCNNode) {
        if root.childNode(withName: "htVsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMethuselahBeardCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMethuselahBeardCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMethuselahBeardCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsiStone(on root: SCNNode) {
        if root.childNode(withName: "htVsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMethuselahBeardCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMethuselahBeardCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMethuselahBeardCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsiBase(on root: SCNNode) {
        if root.childNode(withName: "htVsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMethuselahBeardCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMethuselahBeardCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMethuselahBeardCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

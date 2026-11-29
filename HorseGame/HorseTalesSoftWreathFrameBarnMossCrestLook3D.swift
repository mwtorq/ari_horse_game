import SceneKit
import UIKit

/// Soft HT SoftWreathFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFVBlooms(on: root)
        addJFVStems(on: root)
        addJFVLeaves(on: root)
        addJFVBees(on: root)
        addJFVDew(on: root)
        addJFVGrass(on: root)
        addJFVButterfly(on: root)
        addJFVStone(on: root)
        addJFVSoil(on: root)
        addJFVCloth(on: root)
        addJFVBase(on: root)
        addJFVShadow(on: root)
        polishSoftWreathFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFVStems(on root: SCNNode) {
        if root.childNode(withName: "htJFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFVBees(on root: SCNNode) {
        if root.childNode(withName: "htJFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFVDew(on root: SCNNode) {
        if root.childNode(withName: "htJFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFVStone(on root: SCNNode) {
        if root.childNode(withName: "htJFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFVBase(on root: SCNNode) {
        if root.childNode(withName: "htJFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

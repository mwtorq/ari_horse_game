import SceneKit
import UIKit

/// Soft HT SoftTurgidWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurgidWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIiiBlooms(on: root)
        addIiiStems(on: root)
        addIiiLeaves(on: root)
        addIiiBees(on: root)
        addIiiDew(on: root)
        addIiiGrass(on: root)
        addIiiButterfly(on: root)
        addIiiStone(on: root)
        addIiiSoil(on: root)
        addIiiCloth(on: root)
        addIiiBase(on: root)
        addIiiShadow(on: root)
        polishSoftTurgidWheatCrestMaterials(on: root)
    }

    private static func addIiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurgidWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiiStems(on root: SCNNode) {
        if root.childNode(withName: "htIiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurgidWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurgidWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIiiBees(on root: SCNNode) {
        if root.childNode(withName: "htIiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurgidWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiiDew(on root: SCNNode) {
        if root.childNode(withName: "htIiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurgidWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurgidWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurgidWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiiStone(on root: SCNNode) {
        if root.childNode(withName: "htIiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurgidWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurgidWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurgidWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiiBase(on root: SCNNode) {
        if root.childNode(withName: "htIiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurgidWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTurgidWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurgidWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

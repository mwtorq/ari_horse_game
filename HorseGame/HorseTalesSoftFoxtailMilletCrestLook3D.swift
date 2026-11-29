import SceneKit
import UIKit

/// Soft HT SoftFoxtailMilletCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxtailMilletCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIhhBlooms(on: root)
        addIhhStems(on: root)
        addIhhLeaves(on: root)
        addIhhBees(on: root)
        addIhhDew(on: root)
        addIhhGrass(on: root)
        addIhhButterfly(on: root)
        addIhhStone(on: root)
        addIhhSoil(on: root)
        addIhhCloth(on: root)
        addIhhBase(on: root)
        addIhhShadow(on: root)
        polishSoftFoxtailMilletCrestMaterials(on: root)
    }

    private static func addIhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxtailMilletCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhhStems(on root: SCNNode) {
        if root.childNode(withName: "htIhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxtailMilletCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxtailMilletCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIhhBees(on root: SCNNode) {
        if root.childNode(withName: "htIhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxtailMilletCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhhDew(on root: SCNNode) {
        if root.childNode(withName: "htIhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxtailMilletCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htIhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxtailMilletCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxtailMilletCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIhhStone(on root: SCNNode) {
        if root.childNode(withName: "htIhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxtailMilletCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htIhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htIhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhhBase(on root: SCNNode) {
        if root.childNode(withName: "htIhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htIhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIhhShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailMilletCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxtailMilletCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

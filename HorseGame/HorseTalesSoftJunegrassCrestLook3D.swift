import SceneKit
import UIKit

/// Soft HT SoftJunegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJunegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJngBlooms(on: root)
        addJngStems(on: root)
        addJngLeaves(on: root)
        addJngBees(on: root)
        addJngDew(on: root)
        addJngGrass(on: root)
        addJngButterfly(on: root)
        addJngStone(on: root)
        addJngSoil(on: root)
        addJngCloth(on: root)
        addJngBase(on: root)
        addJngShadow(on: root)
        polishSoftJunegrassCrestMaterials(on: root)
    }

    private static func addJngBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJngBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJunegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJngStems(on root: SCNNode) {
        if root.childNode(withName: "htJngStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJunegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJngLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJngLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJunegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJngBees(on root: SCNNode) {
        if root.childNode(withName: "htJngBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJunegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJngDew(on root: SCNNode) {
        if root.childNode(withName: "htJngDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJunegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJngGrass(on root: SCNNode) {
        if root.childNode(withName: "htJngGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJunegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJngButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJngButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJunegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJngStone(on root: SCNNode) {
        if root.childNode(withName: "htJngStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJunegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJngSoil(on root: SCNNode) {
        if root.childNode(withName: "htJngSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJunegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJngCloth(on root: SCNNode) {
        if root.childNode(withName: "htJngCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJunegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJngBase(on root: SCNNode) {
        if root.childNode(withName: "htJngBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJunegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJngShadow(on root: SCNNode) {
        if root.childNode(withName: "htJngShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJngShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJunegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJunegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

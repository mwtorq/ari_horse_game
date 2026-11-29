import SceneKit
import UIKit

/// Soft HT SoftShirtClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKIBlooms(on: root)
        addIKIStems(on: root)
        addIKILeaves(on: root)
        addIKIBees(on: root)
        addIKIDew(on: root)
        addIKIGrass(on: root)
        addIKIButterfly(on: root)
        addIKIStone(on: root)
        addIKISoil(on: root)
        addIKICloth(on: root)
        addIKIBase(on: root)
        addIKIShadow(on: root)
        polishSoftShirtClothMossCrestMaterials(on: root)
    }

    private static func addIKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKIStems(on root: SCNNode) {
        if root.childNode(withName: "htIKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKIBees(on root: SCNNode) {
        if root.childNode(withName: "htIKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKIDew(on root: SCNNode) {
        if root.childNode(withName: "htIKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKIStone(on root: SCNNode) {
        if root.childNode(withName: "htIKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKISoil(on root: SCNNode) {
        if root.childNode(withName: "htIKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKICloth(on root: SCNNode) {
        if root.childNode(withName: "htIKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKIBase(on root: SCNNode) {
        if root.childNode(withName: "htIKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

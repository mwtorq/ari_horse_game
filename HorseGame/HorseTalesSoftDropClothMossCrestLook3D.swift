import SceneKit
import UIKit

/// Soft HT SoftDropClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHGBlooms(on: root)
        addDHGStems(on: root)
        addDHGLeaves(on: root)
        addDHGBees(on: root)
        addDHGDew(on: root)
        addDHGGrass(on: root)
        addDHGButterfly(on: root)
        addDHGStone(on: root)
        addDHGSoil(on: root)
        addDHGCloth(on: root)
        addDHGBase(on: root)
        addDHGShadow(on: root)
        polishSoftDropClothMossCrestMaterials(on: root)
    }

    private static func addDHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHGStems(on root: SCNNode) {
        if root.childNode(withName: "htDHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHGBees(on root: SCNNode) {
        if root.childNode(withName: "htDHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHGDew(on root: SCNNode) {
        if root.childNode(withName: "htDHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHGStone(on root: SCNNode) {
        if root.childNode(withName: "htDHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDropClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDropClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHGBase(on root: SCNNode) {
        if root.childNode(withName: "htDHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDropClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDropClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftStrapClampWoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapClampWoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHKBlooms(on: root)
        addEHKStems(on: root)
        addEHKLeaves(on: root)
        addEHKBees(on: root)
        addEHKDew(on: root)
        addEHKGrass(on: root)
        addEHKButterfly(on: root)
        addEHKStone(on: root)
        addEHKSoil(on: root)
        addEHKCloth(on: root)
        addEHKBase(on: root)
        addEHKShadow(on: root)
        polishSoftStrapClampWoodMossCrestMaterials(on: root)
    }

    private static func addEHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapClampWoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHKStems(on root: SCNNode) {
        if root.childNode(withName: "htEHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapClampWoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapClampWoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHKBees(on root: SCNNode) {
        if root.childNode(withName: "htEHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapClampWoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHKDew(on root: SCNNode) {
        if root.childNode(withName: "htEHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapClampWoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapClampWoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapClampWoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHKStone(on root: SCNNode) {
        if root.childNode(withName: "htEHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapClampWoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapClampWoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapClampWoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHKBase(on root: SCNNode) {
        if root.childNode(withName: "htEHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapClampWoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapClampWoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapClampWoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftSeaweedMealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeaweedMealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQOBlooms(on: root)
        addDQOStems(on: root)
        addDQOLeaves(on: root)
        addDQOBees(on: root)
        addDQODew(on: root)
        addDQOGrass(on: root)
        addDQOButterfly(on: root)
        addDQOStone(on: root)
        addDQOSoil(on: root)
        addDQOCloth(on: root)
        addDQOBase(on: root)
        addDQOShadow(on: root)
        polishSoftSeaweedMealMossCrestMaterials(on: root)
    }

    private static func addDQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeaweedMealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQOStems(on root: SCNNode) {
        if root.childNode(withName: "htDQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeaweedMealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeaweedMealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQOBees(on root: SCNNode) {
        if root.childNode(withName: "htDQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeaweedMealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQODew(on root: SCNNode) {
        if root.childNode(withName: "htDQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeaweedMealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeaweedMealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeaweedMealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQOStone(on root: SCNNode) {
        if root.childNode(withName: "htDQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeaweedMealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeaweedMealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeaweedMealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQOBase(on root: SCNNode) {
        if root.childNode(withName: "htDQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeaweedMealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSeaweedMealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeaweedMealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

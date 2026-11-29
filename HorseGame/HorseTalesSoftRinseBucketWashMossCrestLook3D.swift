import SceneKit
import UIKit

/// Soft HT SoftRinseBucketWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRinseBucketWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRZBlooms(on: root)
        addFRZStems(on: root)
        addFRZLeaves(on: root)
        addFRZBees(on: root)
        addFRZDew(on: root)
        addFRZGrass(on: root)
        addFRZButterfly(on: root)
        addFRZStone(on: root)
        addFRZSoil(on: root)
        addFRZCloth(on: root)
        addFRZBase(on: root)
        addFRZShadow(on: root)
        polishSoftRinseBucketWashMossCrestMaterials(on: root)
    }

    private static func addFRZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRinseBucketWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRZStems(on root: SCNNode) {
        if root.childNode(withName: "htFRZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRinseBucketWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRinseBucketWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRZBees(on root: SCNNode) {
        if root.childNode(withName: "htFRZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRinseBucketWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRZDew(on root: SCNNode) {
        if root.childNode(withName: "htFRZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRinseBucketWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRinseBucketWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRinseBucketWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRZStone(on root: SCNNode) {
        if root.childNode(withName: "htFRZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRinseBucketWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRinseBucketWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRinseBucketWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRZBase(on root: SCNNode) {
        if root.childNode(withName: "htFRZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRinseBucketWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRinseBucketWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRinseBucketWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

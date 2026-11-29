import SceneKit
import UIKit

/// Soft HT SoftMuckBucketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuckBucketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQFBlooms(on: root)
        addFQFStems(on: root)
        addFQFLeaves(on: root)
        addFQFBees(on: root)
        addFQFDew(on: root)
        addFQFGrass(on: root)
        addFQFButterfly(on: root)
        addFQFStone(on: root)
        addFQFSoil(on: root)
        addFQFCloth(on: root)
        addFQFBase(on: root)
        addFQFShadow(on: root)
        polishSoftMuckBucketBarnMossCrestMaterials(on: root)
    }

    private static func addFQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuckBucketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQFStems(on root: SCNNode) {
        if root.childNode(withName: "htFQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuckBucketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuckBucketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQFBees(on root: SCNNode) {
        if root.childNode(withName: "htFQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuckBucketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQFDew(on root: SCNNode) {
        if root.childNode(withName: "htFQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuckBucketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuckBucketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuckBucketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQFStone(on root: SCNNode) {
        if root.childNode(withName: "htFQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuckBucketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuckBucketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuckBucketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQFBase(on root: SCNNode) {
        if root.childNode(withName: "htFQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuckBucketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuckBucketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuckBucketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftMuckBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuckBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATTBlooms(on: root)
        addATTStems(on: root)
        addATTLeaves(on: root)
        addATTBees(on: root)
        addATTDew(on: root)
        addATTGrass(on: root)
        addATTButterfly(on: root)
        addATTStone(on: root)
        addATTSoil(on: root)
        addATTCloth(on: root)
        addATTBase(on: root)
        addATTShadow(on: root)
        polishSoftMuckBucketMossCrestMaterials(on: root)
    }

    private static func addATTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuckBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATTStems(on root: SCNNode) {
        if root.childNode(withName: "htATTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuckBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuckBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATTBees(on root: SCNNode) {
        if root.childNode(withName: "htATTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuckBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATTDew(on root: SCNNode) {
        if root.childNode(withName: "htATTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuckBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATTGrass(on root: SCNNode) {
        if root.childNode(withName: "htATTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuckBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuckBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATTStone(on root: SCNNode) {
        if root.childNode(withName: "htATTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuckBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATTSoil(on root: SCNNode) {
        if root.childNode(withName: "htATTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMuckBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATTCloth(on root: SCNNode) {
        if root.childNode(withName: "htATTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMuckBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATTBase(on root: SCNNode) {
        if root.childNode(withName: "htATTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMuckBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATTShadow(on root: SCNNode) {
        if root.childNode(withName: "htATTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMuckBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuckBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

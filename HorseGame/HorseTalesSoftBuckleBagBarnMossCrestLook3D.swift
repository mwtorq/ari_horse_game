import SceneKit
import UIKit

/// Soft HT SoftBuckleBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOTBlooms(on: root)
        addKOTStems(on: root)
        addKOTLeaves(on: root)
        addKOTBees(on: root)
        addKOTDew(on: root)
        addKOTGrass(on: root)
        addKOTButterfly(on: root)
        addKOTStone(on: root)
        addKOTSoil(on: root)
        addKOTCloth(on: root)
        addKOTBase(on: root)
        addKOTShadow(on: root)
        polishSoftBuckleBagBarnMossCrestMaterials(on: root)
    }

    private static func addKOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOTStems(on root: SCNNode) {
        if root.childNode(withName: "htKOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOTBees(on root: SCNNode) {
        if root.childNode(withName: "htKOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOTDew(on root: SCNNode) {
        if root.childNode(withName: "htKOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOTStone(on root: SCNNode) {
        if root.childNode(withName: "htKOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOTBase(on root: SCNNode) {
        if root.childNode(withName: "htKOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBandMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMZBlooms(on: root)
        addKMZStems(on: root)
        addKMZLeaves(on: root)
        addKMZBees(on: root)
        addKMZDew(on: root)
        addKMZGrass(on: root)
        addKMZButterfly(on: root)
        addKMZStone(on: root)
        addKMZSoil(on: root)
        addKMZCloth(on: root)
        addKMZBase(on: root)
        addKMZShadow(on: root)
        polishSoftBandMountBarnMossCrestMaterials(on: root)
    }

    private static func addKMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMZStems(on root: SCNNode) {
        if root.childNode(withName: "htKMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMZBees(on root: SCNNode) {
        if root.childNode(withName: "htKMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMZDew(on root: SCNNode) {
        if root.childNode(withName: "htKMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMZStone(on root: SCNNode) {
        if root.childNode(withName: "htKMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMZBase(on root: SCNNode) {
        if root.childNode(withName: "htKMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

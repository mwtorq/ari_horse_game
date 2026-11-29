import SceneKit
import UIKit

/// Soft HT SoftSpurBandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurBandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICKBlooms(on: root)
        addICKStems(on: root)
        addICKLeaves(on: root)
        addICKBees(on: root)
        addICKDew(on: root)
        addICKGrass(on: root)
        addICKButterfly(on: root)
        addICKStone(on: root)
        addICKSoil(on: root)
        addICKCloth(on: root)
        addICKBase(on: root)
        addICKShadow(on: root)
        polishSoftSpurBandBarnMossCrestMaterials(on: root)
    }

    private static func addICKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurBandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICKStems(on root: SCNNode) {
        if root.childNode(withName: "htICKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurBandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurBandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICKBees(on root: SCNNode) {
        if root.childNode(withName: "htICKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurBandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICKDew(on root: SCNNode) {
        if root.childNode(withName: "htICKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurBandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICKGrass(on root: SCNNode) {
        if root.childNode(withName: "htICKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurBandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurBandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICKStone(on root: SCNNode) {
        if root.childNode(withName: "htICKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurBandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICKSoil(on root: SCNNode) {
        if root.childNode(withName: "htICKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurBandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICKCloth(on root: SCNNode) {
        if root.childNode(withName: "htICKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurBandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICKBase(on root: SCNNode) {
        if root.childNode(withName: "htICKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurBandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICKShadow(on root: SCNNode) {
        if root.childNode(withName: "htICKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurBandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurBandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

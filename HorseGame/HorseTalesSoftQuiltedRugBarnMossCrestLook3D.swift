import SceneKit
import UIKit

/// Soft HT SoftQuiltedRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltedRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHKBlooms(on: root)
        addFHKStems(on: root)
        addFHKLeaves(on: root)
        addFHKBees(on: root)
        addFHKDew(on: root)
        addFHKGrass(on: root)
        addFHKButterfly(on: root)
        addFHKStone(on: root)
        addFHKSoil(on: root)
        addFHKCloth(on: root)
        addFHKBase(on: root)
        addFHKShadow(on: root)
        polishSoftQuiltedRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltedRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHKStems(on root: SCNNode) {
        if root.childNode(withName: "htFHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltedRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltedRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHKBees(on root: SCNNode) {
        if root.childNode(withName: "htFHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltedRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHKDew(on root: SCNNode) {
        if root.childNode(withName: "htFHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltedRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltedRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltedRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHKStone(on root: SCNNode) {
        if root.childNode(withName: "htFHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltedRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuiltedRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuiltedRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHKBase(on root: SCNNode) {
        if root.childNode(withName: "htFHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuiltedRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuiltedRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltedRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftWhiteCloverPatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteCloverPatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAKBlooms(on: root)
        addAAKStems(on: root)
        addAAKLeaves(on: root)
        addAAKBees(on: root)
        addAAKDew(on: root)
        addAAKGrass(on: root)
        addAAKButterfly(on: root)
        addAAKStone(on: root)
        addAAKSoil(on: root)
        addAAKCloth(on: root)
        addAAKBase(on: root)
        addAAKShadow(on: root)
        polishSoftWhiteCloverPatchMossCrestMaterials(on: root)
    }

    private static func addAAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteCloverPatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAKStems(on root: SCNNode) {
        if root.childNode(withName: "htAAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteCloverPatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteCloverPatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAKBees(on root: SCNNode) {
        if root.childNode(withName: "htAAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteCloverPatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAKDew(on root: SCNNode) {
        if root.childNode(withName: "htAAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteCloverPatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteCloverPatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteCloverPatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAKStone(on root: SCNNode) {
        if root.childNode(withName: "htAAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteCloverPatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteCloverPatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteCloverPatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAKBase(on root: SCNNode) {
        if root.childNode(withName: "htAAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteCloverPatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteCloverPatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteCloverPatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

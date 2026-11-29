import SceneKit
import UIKit

/// Soft HT SoftShellBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShellBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXleBlooms(on: root)
        addXleStems(on: root)
        addXleLeaves(on: root)
        addXleBees(on: root)
        addXleDew(on: root)
        addXleGrass(on: root)
        addXleButterfly(on: root)
        addXleStone(on: root)
        addXleSoil(on: root)
        addXleCloth(on: root)
        addXleBase(on: root)
        addXleShadow(on: root)
        polishSoftShellBucketMossCrestMaterials(on: root)
    }

    private static func addXleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShellBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXleStems(on root: SCNNode) {
        if root.childNode(withName: "htXleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShellBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShellBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXleBees(on root: SCNNode) {
        if root.childNode(withName: "htXleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShellBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXleDew(on root: SCNNode) {
        if root.childNode(withName: "htXleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShellBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXleGrass(on root: SCNNode) {
        if root.childNode(withName: "htXleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShellBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShellBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXleStone(on root: SCNNode) {
        if root.childNode(withName: "htXleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShellBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXleSoil(on root: SCNNode) {
        if root.childNode(withName: "htXleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShellBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXleCloth(on root: SCNNode) {
        if root.childNode(withName: "htXleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShellBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXleBase(on root: SCNNode) {
        if root.childNode(withName: "htXleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShellBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXleShadow(on root: SCNNode) {
        if root.childNode(withName: "htXleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXleShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShellBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShellBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

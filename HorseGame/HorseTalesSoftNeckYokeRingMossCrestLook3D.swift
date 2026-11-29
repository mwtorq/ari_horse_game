import SceneKit
import UIKit

/// Soft HT SoftNeckYokeRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckYokeRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBRBlooms(on: root)
        addCBRStems(on: root)
        addCBRLeaves(on: root)
        addCBRBees(on: root)
        addCBRDew(on: root)
        addCBRGrass(on: root)
        addCBRButterfly(on: root)
        addCBRStone(on: root)
        addCBRSoil(on: root)
        addCBRCloth(on: root)
        addCBRBase(on: root)
        addCBRShadow(on: root)
        polishSoftNeckYokeRingMossCrestMaterials(on: root)
    }

    private static func addCBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckYokeRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBRStems(on root: SCNNode) {
        if root.childNode(withName: "htCBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckYokeRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckYokeRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBRBees(on root: SCNNode) {
        if root.childNode(withName: "htCBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckYokeRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBRDew(on root: SCNNode) {
        if root.childNode(withName: "htCBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckYokeRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckYokeRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckYokeRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBRStone(on root: SCNNode) {
        if root.childNode(withName: "htCBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckYokeRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeckYokeRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeckYokeRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBRBase(on root: SCNNode) {
        if root.childNode(withName: "htCBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeckYokeRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeckYokeRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckYokeRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

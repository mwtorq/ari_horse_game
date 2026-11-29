import SceneKit
import UIKit

/// Soft HT SoftSmokeDetectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmokeDetectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBABlooms(on: root)
        addEBAStems(on: root)
        addEBALeaves(on: root)
        addEBABees(on: root)
        addEBADew(on: root)
        addEBAGrass(on: root)
        addEBAButterfly(on: root)
        addEBAStone(on: root)
        addEBASoil(on: root)
        addEBACloth(on: root)
        addEBABase(on: root)
        addEBAShadow(on: root)
        polishSoftSmokeDetectorMossCrestMaterials(on: root)
    }

    private static func addEBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmokeDetectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBAStems(on root: SCNNode) {
        if root.childNode(withName: "htEBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmokeDetectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmokeDetectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBABees(on root: SCNNode) {
        if root.childNode(withName: "htEBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmokeDetectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBADew(on root: SCNNode) {
        if root.childNode(withName: "htEBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmokeDetectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmokeDetectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmokeDetectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBAStone(on root: SCNNode) {
        if root.childNode(withName: "htEBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmokeDetectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBASoil(on root: SCNNode) {
        if root.childNode(withName: "htEBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokeDetectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBACloth(on root: SCNNode) {
        if root.childNode(withName: "htEBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokeDetectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBABase(on root: SCNNode) {
        if root.childNode(withName: "htEBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokeDetectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokeDetectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmokeDetectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

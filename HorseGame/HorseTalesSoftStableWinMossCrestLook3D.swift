import SceneKit
import UIKit

/// Soft HT SoftStableWinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableWinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQSBlooms(on: root)
        addGQSStems(on: root)
        addGQSLeaves(on: root)
        addGQSBees(on: root)
        addGQSDew(on: root)
        addGQSGrass(on: root)
        addGQSButterfly(on: root)
        addGQSStone(on: root)
        addGQSSoil(on: root)
        addGQSCloth(on: root)
        addGQSBase(on: root)
        addGQSShadow(on: root)
        polishSoftStableWinMossCrestMaterials(on: root)
    }

    private static func addGQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableWinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQSStems(on root: SCNNode) {
        if root.childNode(withName: "htGQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableWinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableWinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQSBees(on root: SCNNode) {
        if root.childNode(withName: "htGQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableWinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQSDew(on root: SCNNode) {
        if root.childNode(withName: "htGQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableWinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableWinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableWinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQSStone(on root: SCNNode) {
        if root.childNode(withName: "htGQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableWinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableWinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableWinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQSBase(on root: SCNNode) {
        if root.childNode(withName: "htGQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableWinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableWinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableWinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftAlluvialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlluvialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFimBlooms(on: root)
        addFimStems(on: root)
        addFimLeaves(on: root)
        addFimBees(on: root)
        addFimDew(on: root)
        addFimGrass(on: root)
        addFimButterfly(on: root)
        addFimStone(on: root)
        addFimSoil(on: root)
        addFimCloth(on: root)
        addFimBase(on: root)
        addFimShadow(on: root)
        polishSoftAlluvialMossCrestMaterials(on: root)
    }

    private static func addFimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlluvialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFimStems(on root: SCNNode) {
        if root.childNode(withName: "htFimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlluvialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlluvialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFimBees(on root: SCNNode) {
        if root.childNode(withName: "htFimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlluvialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFimDew(on root: SCNNode) {
        if root.childNode(withName: "htFimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlluvialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFimGrass(on root: SCNNode) {
        if root.childNode(withName: "htFimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlluvialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlluvialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFimStone(on root: SCNNode) {
        if root.childNode(withName: "htFimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlluvialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFimSoil(on root: SCNNode) {
        if root.childNode(withName: "htFimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlluvialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFimCloth(on root: SCNNode) {
        if root.childNode(withName: "htFimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlluvialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFimBase(on root: SCNNode) {
        if root.childNode(withName: "htFimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlluvialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFimShadow(on root: SCNNode) {
        if root.childNode(withName: "htFimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFimShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlluvialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlluvialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

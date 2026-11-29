import SceneKit
import UIKit

/// Soft HT SoftBayLeafRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayLeafRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGOBlooms(on: root)
        addAGOStems(on: root)
        addAGOLeaves(on: root)
        addAGOBees(on: root)
        addAGODew(on: root)
        addAGOGrass(on: root)
        addAGOButterfly(on: root)
        addAGOStone(on: root)
        addAGOSoil(on: root)
        addAGOCloth(on: root)
        addAGOBase(on: root)
        addAGOShadow(on: root)
        polishSoftBayLeafRowMossCrestMaterials(on: root)
    }

    private static func addAGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayLeafRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGOStems(on root: SCNNode) {
        if root.childNode(withName: "htAGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayLeafRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayLeafRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGOBees(on root: SCNNode) {
        if root.childNode(withName: "htAGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayLeafRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGODew(on root: SCNNode) {
        if root.childNode(withName: "htAGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayLeafRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayLeafRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayLeafRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGOStone(on root: SCNNode) {
        if root.childNode(withName: "htAGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayLeafRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGOBase(on root: SCNNode) {
        if root.childNode(withName: "htAGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayLeafRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

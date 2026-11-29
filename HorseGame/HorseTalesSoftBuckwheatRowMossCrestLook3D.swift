import SceneKit
import UIKit

/// Soft HT SoftBuckwheatRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckwheatRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAECBlooms(on: root)
        addAECStems(on: root)
        addAECLeaves(on: root)
        addAECBees(on: root)
        addAECDew(on: root)
        addAECGrass(on: root)
        addAECButterfly(on: root)
        addAECStone(on: root)
        addAECSoil(on: root)
        addAECCloth(on: root)
        addAECBase(on: root)
        addAECShadow(on: root)
        polishSoftBuckwheatRowMossCrestMaterials(on: root)
    }

    private static func addAECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckwheatRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAECStems(on root: SCNNode) {
        if root.childNode(withName: "htAECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckwheatRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckwheatRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAECBees(on root: SCNNode) {
        if root.childNode(withName: "htAECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckwheatRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAECDew(on root: SCNNode) {
        if root.childNode(withName: "htAECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckwheatRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAECGrass(on root: SCNNode) {
        if root.childNode(withName: "htAECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckwheatRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckwheatRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAECStone(on root: SCNNode) {
        if root.childNode(withName: "htAECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckwheatRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAECSoil(on root: SCNNode) {
        if root.childNode(withName: "htAECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAECCloth(on root: SCNNode) {
        if root.childNode(withName: "htAECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAECBase(on root: SCNNode) {
        if root.childNode(withName: "htAECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAECShadow(on root: SCNNode) {
        if root.childNode(withName: "htAECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAECShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckwheatRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

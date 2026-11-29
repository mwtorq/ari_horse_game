import SceneKit
import UIKit

/// Soft HT SoftGloveOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIECBlooms(on: root)
        addIECStems(on: root)
        addIECLeaves(on: root)
        addIECBees(on: root)
        addIECDew(on: root)
        addIECGrass(on: root)
        addIECButterfly(on: root)
        addIECStone(on: root)
        addIECSoil(on: root)
        addIECCloth(on: root)
        addIECBase(on: root)
        addIECShadow(on: root)
        polishSoftGloveOilBarnMossCrestMaterials(on: root)
    }

    private static func addIECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIECStems(on root: SCNNode) {
        if root.childNode(withName: "htIECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIECBees(on root: SCNNode) {
        if root.childNode(withName: "htIECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIECDew(on root: SCNNode) {
        if root.childNode(withName: "htIECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIECGrass(on root: SCNNode) {
        if root.childNode(withName: "htIECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIECStone(on root: SCNNode) {
        if root.childNode(withName: "htIECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIECSoil(on root: SCNNode) {
        if root.childNode(withName: "htIECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIECCloth(on root: SCNNode) {
        if root.childNode(withName: "htIECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIECBase(on root: SCNNode) {
        if root.childNode(withName: "htIECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIECShadow(on root: SCNNode) {
        if root.childNode(withName: "htIECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIECShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGloveOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

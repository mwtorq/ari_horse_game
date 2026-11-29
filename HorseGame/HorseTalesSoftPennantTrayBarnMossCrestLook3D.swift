import SceneKit
import UIKit

/// Soft HT SoftPennantTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWCBlooms(on: root)
        addIWCStems(on: root)
        addIWCLeaves(on: root)
        addIWCBees(on: root)
        addIWCDew(on: root)
        addIWCGrass(on: root)
        addIWCButterfly(on: root)
        addIWCStone(on: root)
        addIWCSoil(on: root)
        addIWCCloth(on: root)
        addIWCBase(on: root)
        addIWCShadow(on: root)
        polishSoftPennantTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWCStems(on root: SCNNode) {
        if root.childNode(withName: "htIWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWCBees(on root: SCNNode) {
        if root.childNode(withName: "htIWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWCDew(on root: SCNNode) {
        if root.childNode(withName: "htIWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWCStone(on root: SCNNode) {
        if root.childNode(withName: "htIWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWCBase(on root: SCNNode) {
        if root.childNode(withName: "htIWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

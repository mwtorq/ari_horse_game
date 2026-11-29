import SceneKit
import UIKit

/// Soft HT SoftPennantPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVCBlooms(on: root)
        addIVCStems(on: root)
        addIVCLeaves(on: root)
        addIVCBees(on: root)
        addIVCDew(on: root)
        addIVCGrass(on: root)
        addIVCButterfly(on: root)
        addIVCStone(on: root)
        addIVCSoil(on: root)
        addIVCCloth(on: root)
        addIVCBase(on: root)
        addIVCShadow(on: root)
        polishSoftPennantPinkBarnMossCrestMaterials(on: root)
    }

    private static func addIVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVCStems(on root: SCNNode) {
        if root.childNode(withName: "htIVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVCBees(on root: SCNNode) {
        if root.childNode(withName: "htIVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVCDew(on root: SCNNode) {
        if root.childNode(withName: "htIVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVCStone(on root: SCNNode) {
        if root.childNode(withName: "htIVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVCBase(on root: SCNNode) {
        if root.childNode(withName: "htIVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

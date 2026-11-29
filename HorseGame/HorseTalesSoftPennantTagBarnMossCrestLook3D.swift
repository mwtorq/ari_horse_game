import SceneKit
import UIKit

/// Soft HT SoftPennantTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVMBlooms(on: root)
        addIVMStems(on: root)
        addIVMLeaves(on: root)
        addIVMBees(on: root)
        addIVMDew(on: root)
        addIVMGrass(on: root)
        addIVMButterfly(on: root)
        addIVMStone(on: root)
        addIVMSoil(on: root)
        addIVMCloth(on: root)
        addIVMBase(on: root)
        addIVMShadow(on: root)
        polishSoftPennantTagBarnMossCrestMaterials(on: root)
    }

    private static func addIVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVMStems(on root: SCNNode) {
        if root.childNode(withName: "htIVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVMBees(on root: SCNNode) {
        if root.childNode(withName: "htIVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVMDew(on root: SCNNode) {
        if root.childNode(withName: "htIVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVMStone(on root: SCNNode) {
        if root.childNode(withName: "htIVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVMBase(on root: SCNNode) {
        if root.childNode(withName: "htIVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

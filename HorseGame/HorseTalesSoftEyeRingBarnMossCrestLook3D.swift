import SceneKit
import UIKit

/// Soft HT SoftEyeRingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeRingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFOBlooms(on: root)
        addKFOStems(on: root)
        addKFOLeaves(on: root)
        addKFOBees(on: root)
        addKFODew(on: root)
        addKFOGrass(on: root)
        addKFOButterfly(on: root)
        addKFOStone(on: root)
        addKFOSoil(on: root)
        addKFOCloth(on: root)
        addKFOBase(on: root)
        addKFOShadow(on: root)
        polishSoftEyeRingBarnMossCrestMaterials(on: root)
    }

    private static func addKFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeRingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFOStems(on root: SCNNode) {
        if root.childNode(withName: "htKFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeRingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeRingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFOBees(on root: SCNNode) {
        if root.childNode(withName: "htKFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeRingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFODew(on root: SCNNode) {
        if root.childNode(withName: "htKFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeRingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeRingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeRingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFOStone(on root: SCNNode) {
        if root.childNode(withName: "htKFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeRingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFOBase(on root: SCNNode) {
        if root.childNode(withName: "htKFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeRingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeRingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

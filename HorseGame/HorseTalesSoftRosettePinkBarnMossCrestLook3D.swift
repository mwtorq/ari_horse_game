import SceneKit
import UIKit

/// Soft HT SoftRosettePinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosettePinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRKBlooms(on: root)
        addIRKStems(on: root)
        addIRKLeaves(on: root)
        addIRKBees(on: root)
        addIRKDew(on: root)
        addIRKGrass(on: root)
        addIRKButterfly(on: root)
        addIRKStone(on: root)
        addIRKSoil(on: root)
        addIRKCloth(on: root)
        addIRKBase(on: root)
        addIRKShadow(on: root)
        polishSoftRosettePinkBarnMossCrestMaterials(on: root)
    }

    private static func addIRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosettePinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRKStems(on root: SCNNode) {
        if root.childNode(withName: "htIRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosettePinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosettePinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRKBees(on root: SCNNode) {
        if root.childNode(withName: "htIRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosettePinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRKDew(on root: SCNNode) {
        if root.childNode(withName: "htIRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosettePinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosettePinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosettePinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRKStone(on root: SCNNode) {
        if root.childNode(withName: "htIRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosettePinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosettePinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosettePinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRKBase(on root: SCNNode) {
        if root.childNode(withName: "htIRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosettePinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosettePinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosettePinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

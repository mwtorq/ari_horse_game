import SceneKit
import UIKit

/// Soft HT SoftSpurDummyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurDummyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBLBlooms(on: root)
        addIBLStems(on: root)
        addIBLLeaves(on: root)
        addIBLBees(on: root)
        addIBLDew(on: root)
        addIBLGrass(on: root)
        addIBLButterfly(on: root)
        addIBLStone(on: root)
        addIBLSoil(on: root)
        addIBLCloth(on: root)
        addIBLBase(on: root)
        addIBLShadow(on: root)
        polishSoftSpurDummyBarnMossCrestMaterials(on: root)
    }

    private static func addIBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurDummyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBLStems(on root: SCNNode) {
        if root.childNode(withName: "htIBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurDummyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurDummyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBLBees(on root: SCNNode) {
        if root.childNode(withName: "htIBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurDummyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBLDew(on root: SCNNode) {
        if root.childNode(withName: "htIBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurDummyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurDummyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurDummyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBLStone(on root: SCNNode) {
        if root.childNode(withName: "htIBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurDummyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurDummyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurDummyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBLBase(on root: SCNNode) {
        if root.childNode(withName: "htIBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurDummyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurDummyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurDummyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

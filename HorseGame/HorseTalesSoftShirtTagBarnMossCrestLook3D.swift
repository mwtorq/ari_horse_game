import SceneKit
import UIKit

/// Soft HT SoftShirtTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKLBlooms(on: root)
        addIKLStems(on: root)
        addIKLLeaves(on: root)
        addIKLBees(on: root)
        addIKLDew(on: root)
        addIKLGrass(on: root)
        addIKLButterfly(on: root)
        addIKLStone(on: root)
        addIKLSoil(on: root)
        addIKLCloth(on: root)
        addIKLBase(on: root)
        addIKLShadow(on: root)
        polishSoftShirtTagBarnMossCrestMaterials(on: root)
    }

    private static func addIKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKLStems(on root: SCNNode) {
        if root.childNode(withName: "htIKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKLBees(on root: SCNNode) {
        if root.childNode(withName: "htIKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKLDew(on root: SCNNode) {
        if root.childNode(withName: "htIKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKLStone(on root: SCNNode) {
        if root.childNode(withName: "htIKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKLBase(on root: SCNNode) {
        if root.childNode(withName: "htIKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

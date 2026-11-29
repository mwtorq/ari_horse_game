import SceneKit
import UIKit

/// Soft HT SoftSpurRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBOBlooms(on: root)
        addIBOStems(on: root)
        addIBOLeaves(on: root)
        addIBOBees(on: root)
        addIBODew(on: root)
        addIBOGrass(on: root)
        addIBOButterfly(on: root)
        addIBOStone(on: root)
        addIBOSoil(on: root)
        addIBOCloth(on: root)
        addIBOBase(on: root)
        addIBOShadow(on: root)
        polishSoftSpurRackBarnMossCrestMaterials(on: root)
    }

    private static func addIBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBOStems(on root: SCNNode) {
        if root.childNode(withName: "htIBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBOBees(on root: SCNNode) {
        if root.childNode(withName: "htIBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBODew(on root: SCNNode) {
        if root.childNode(withName: "htIBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBOStone(on root: SCNNode) {
        if root.childNode(withName: "htIBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBOBase(on root: SCNNode) {
        if root.childNode(withName: "htIBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

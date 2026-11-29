import SceneKit
import UIKit

/// Soft HT SoftGloveRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEABlooms(on: root)
        addIEAStems(on: root)
        addIEALeaves(on: root)
        addIEABees(on: root)
        addIEADew(on: root)
        addIEAGrass(on: root)
        addIEAButterfly(on: root)
        addIEAStone(on: root)
        addIEASoil(on: root)
        addIEACloth(on: root)
        addIEABase(on: root)
        addIEAShadow(on: root)
        polishSoftGloveRackBarnMossCrestMaterials(on: root)
    }

    private static func addIEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEAStems(on root: SCNNode) {
        if root.childNode(withName: "htIEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEABees(on root: SCNNode) {
        if root.childNode(withName: "htIEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEADew(on root: SCNNode) {
        if root.childNode(withName: "htIEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEAStone(on root: SCNNode) {
        if root.childNode(withName: "htIEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEASoil(on root: SCNNode) {
        if root.childNode(withName: "htIEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEACloth(on root: SCNNode) {
        if root.childNode(withName: "htIEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEABase(on root: SCNNode) {
        if root.childNode(withName: "htIEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

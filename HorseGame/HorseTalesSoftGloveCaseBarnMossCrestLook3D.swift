import SceneKit
import UIKit

/// Soft HT SoftGloveCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIETBlooms(on: root)
        addIETStems(on: root)
        addIETLeaves(on: root)
        addIETBees(on: root)
        addIETDew(on: root)
        addIETGrass(on: root)
        addIETButterfly(on: root)
        addIETStone(on: root)
        addIETSoil(on: root)
        addIETCloth(on: root)
        addIETBase(on: root)
        addIETShadow(on: root)
        polishSoftGloveCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIETStems(on root: SCNNode) {
        if root.childNode(withName: "htIETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIETBees(on root: SCNNode) {
        if root.childNode(withName: "htIETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIETDew(on root: SCNNode) {
        if root.childNode(withName: "htIETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIETGrass(on root: SCNNode) {
        if root.childNode(withName: "htIETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIETStone(on root: SCNNode) {
        if root.childNode(withName: "htIETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIETSoil(on root: SCNNode) {
        if root.childNode(withName: "htIETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIETCloth(on root: SCNNode) {
        if root.childNode(withName: "htIETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIETBase(on root: SCNNode) {
        if root.childNode(withName: "htIETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIETShadow(on root: SCNNode) {
        if root.childNode(withName: "htIETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIETShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftGallinuleNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGallinuleNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLLBlooms(on: root)
        addBLLStems(on: root)
        addBLLLeaves(on: root)
        addBLLBees(on: root)
        addBLLDew(on: root)
        addBLLGrass(on: root)
        addBLLButterfly(on: root)
        addBLLStone(on: root)
        addBLLSoil(on: root)
        addBLLCloth(on: root)
        addBLLBase(on: root)
        addBLLShadow(on: root)
        polishSoftGallinuleNestMossCrestMaterials(on: root)
    }

    private static func addBLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGallinuleNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLLStems(on root: SCNNode) {
        if root.childNode(withName: "htBLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGallinuleNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGallinuleNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLLBees(on root: SCNNode) {
        if root.childNode(withName: "htBLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGallinuleNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLLDew(on root: SCNNode) {
        if root.childNode(withName: "htBLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGallinuleNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGallinuleNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGallinuleNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLLStone(on root: SCNNode) {
        if root.childNode(withName: "htBLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGallinuleNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinuleNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinuleNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLLBase(on root: SCNNode) {
        if root.childNode(withName: "htBLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinuleNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinuleNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGallinuleNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

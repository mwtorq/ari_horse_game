import SceneKit
import UIKit

/// Soft HT SoftElderberryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElderberryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEleBlooms(on: root)
        addEleStems(on: root)
        addEleLeaves(on: root)
        addEleBees(on: root)
        addEleDew(on: root)
        addEleGrass(on: root)
        addEleButterfly(on: root)
        addEleStone(on: root)
        addEleSoil(on: root)
        addEleCloth(on: root)
        addEleBase(on: root)
        addEleShadow(on: root)
        polishSoftElderberryCrestMaterials(on: root)
    }

    private static func addEleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softElderberryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEleStems(on root: SCNNode) {
        if root.childNode(withName: "htEleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softElderberryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softElderberryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEleBees(on root: SCNNode) {
        if root.childNode(withName: "htEleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softElderberryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEleDew(on root: SCNNode) {
        if root.childNode(withName: "htEleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softElderberryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEleGrass(on root: SCNNode) {
        if root.childNode(withName: "htEleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softElderberryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softElderberryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEleStone(on root: SCNNode) {
        if root.childNode(withName: "htEleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softElderberryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEleSoil(on root: SCNNode) {
        if root.childNode(withName: "htEleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softElderberryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEleCloth(on root: SCNNode) {
        if root.childNode(withName: "htEleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softElderberryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEleBase(on root: SCNNode) {
        if root.childNode(withName: "htEleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softElderberryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEleShadow(on root: SCNNode) {
        if root.childNode(withName: "htEleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEleShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softElderberryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElderberryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

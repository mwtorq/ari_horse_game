import SceneKit
import UIKit

/// Soft HT SoftChoreBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChoreBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDTBlooms(on: root)
        addBDTStems(on: root)
        addBDTLeaves(on: root)
        addBDTBees(on: root)
        addBDTDew(on: root)
        addBDTGrass(on: root)
        addBDTButterfly(on: root)
        addBDTStone(on: root)
        addBDTSoil(on: root)
        addBDTCloth(on: root)
        addBDTBase(on: root)
        addBDTShadow(on: root)
        polishSoftChoreBoardMossCrestMaterials(on: root)
    }

    private static func addBDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChoreBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDTStems(on root: SCNNode) {
        if root.childNode(withName: "htBDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChoreBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChoreBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDTBees(on root: SCNNode) {
        if root.childNode(withName: "htBDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChoreBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDTDew(on root: SCNNode) {
        if root.childNode(withName: "htBDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChoreBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChoreBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChoreBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDTStone(on root: SCNNode) {
        if root.childNode(withName: "htBDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChoreBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChoreBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChoreBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDTBase(on root: SCNNode) {
        if root.childNode(withName: "htBDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChoreBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChoreBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChoreBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

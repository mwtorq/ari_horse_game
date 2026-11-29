import SceneKit
import UIKit

/// Soft HT SoftSkimmerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkimmerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLTBlooms(on: root)
        addBLTStems(on: root)
        addBLTLeaves(on: root)
        addBLTBees(on: root)
        addBLTDew(on: root)
        addBLTGrass(on: root)
        addBLTButterfly(on: root)
        addBLTStone(on: root)
        addBLTSoil(on: root)
        addBLTCloth(on: root)
        addBLTBase(on: root)
        addBLTShadow(on: root)
        polishSoftSkimmerNestMossCrestMaterials(on: root)
    }

    private static func addBLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkimmerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLTStems(on root: SCNNode) {
        if root.childNode(withName: "htBLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkimmerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkimmerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLTBees(on root: SCNNode) {
        if root.childNode(withName: "htBLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkimmerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLTDew(on root: SCNNode) {
        if root.childNode(withName: "htBLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkimmerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkimmerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkimmerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLTStone(on root: SCNNode) {
        if root.childNode(withName: "htBLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkimmerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkimmerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkimmerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLTBase(on root: SCNNode) {
        if root.childNode(withName: "htBLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkimmerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkimmerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkimmerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

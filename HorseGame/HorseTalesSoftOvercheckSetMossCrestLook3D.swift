import SceneKit
import UIKit

/// Soft HT SoftOvercheckSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvercheckSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVTBlooms(on: root)
        addBVTStems(on: root)
        addBVTLeaves(on: root)
        addBVTBees(on: root)
        addBVTDew(on: root)
        addBVTGrass(on: root)
        addBVTButterfly(on: root)
        addBVTStone(on: root)
        addBVTSoil(on: root)
        addBVTCloth(on: root)
        addBVTBase(on: root)
        addBVTShadow(on: root)
        polishSoftOvercheckSetMossCrestMaterials(on: root)
    }

    private static func addBVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvercheckSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVTStems(on root: SCNNode) {
        if root.childNode(withName: "htBVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvercheckSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvercheckSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVTBees(on root: SCNNode) {
        if root.childNode(withName: "htBVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvercheckSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVTDew(on root: SCNNode) {
        if root.childNode(withName: "htBVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvercheckSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvercheckSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvercheckSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVTStone(on root: SCNNode) {
        if root.childNode(withName: "htBVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvercheckSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVTBase(on root: SCNNode) {
        if root.childNode(withName: "htBVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvercheckSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

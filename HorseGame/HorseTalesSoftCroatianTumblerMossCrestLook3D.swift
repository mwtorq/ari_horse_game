import SceneKit
import UIKit

/// Soft HT SoftCroatianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCroatianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRABlooms(on: root)
        addBRAStems(on: root)
        addBRALeaves(on: root)
        addBRABees(on: root)
        addBRADew(on: root)
        addBRAGrass(on: root)
        addBRAButterfly(on: root)
        addBRAStone(on: root)
        addBRASoil(on: root)
        addBRACloth(on: root)
        addBRABase(on: root)
        addBRAShadow(on: root)
        polishSoftCroatianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCroatianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRAStems(on root: SCNNode) {
        if root.childNode(withName: "htBRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCroatianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCroatianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRABees(on root: SCNNode) {
        if root.childNode(withName: "htBRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCroatianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRADew(on root: SCNNode) {
        if root.childNode(withName: "htBRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCroatianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCroatianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCroatianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRAStone(on root: SCNNode) {
        if root.childNode(withName: "htBRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCroatianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRASoil(on root: SCNNode) {
        if root.childNode(withName: "htBRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCroatianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRACloth(on root: SCNNode) {
        if root.childNode(withName: "htBRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCroatianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRABase(on root: SCNNode) {
        if root.childNode(withName: "htBRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCroatianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCroatianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCroatianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

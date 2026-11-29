import SceneKit
import UIKit

/// Soft HT SoftYuleLogMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYuleLogMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addByjBlooms(on: root)
        addByjStems(on: root)
        addByjLeaves(on: root)
        addByjBees(on: root)
        addByjDew(on: root)
        addByjGrass(on: root)
        addByjButterfly(on: root)
        addByjStone(on: root)
        addByjSoil(on: root)
        addByjCloth(on: root)
        addByjBase(on: root)
        addByjShadow(on: root)
        polishSoftYuleLogMossCrestMaterials(on: root)
    }

    private static func addByjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htByjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softYuleLogMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByjStems(on root: SCNNode) {
        if root.childNode(withName: "htByjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softYuleLogMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htByjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softYuleLogMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addByjBees(on root: SCNNode) {
        if root.childNode(withName: "htByjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softYuleLogMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByjDew(on root: SCNNode) {
        if root.childNode(withName: "htByjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softYuleLogMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addByjGrass(on root: SCNNode) {
        if root.childNode(withName: "htByjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softYuleLogMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addByjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htByjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softYuleLogMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByjStone(on root: SCNNode) {
        if root.childNode(withName: "htByjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softYuleLogMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByjSoil(on root: SCNNode) {
        if root.childNode(withName: "htByjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuleLogMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByjCloth(on root: SCNNode) {
        if root.childNode(withName: "htByjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuleLogMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByjBase(on root: SCNNode) {
        if root.childNode(withName: "htByjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuleLogMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByjShadow(on root: SCNNode) {
        if root.childNode(withName: "htByjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softYuleLogMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYuleLogMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

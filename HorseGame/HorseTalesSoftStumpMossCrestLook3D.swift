import SceneKit
import UIKit

/// Soft HT SoftStumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStuBlooms(on: root)
        addStuStems(on: root)
        addStuLeaves(on: root)
        addStuBees(on: root)
        addStuDew(on: root)
        addStuGrass(on: root)
        addStuButterfly(on: root)
        addStuStone(on: root)
        addStuSoil(on: root)
        addStuCloth(on: root)
        addStuBase(on: root)
        addStuShadow(on: root)
        polishSoftStumpMossCrestMaterials(on: root)
    }

    private static func addStuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStuStems(on root: SCNNode) {
        if root.childNode(withName: "htStuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStuBees(on root: SCNNode) {
        if root.childNode(withName: "htStuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStuDew(on root: SCNNode) {
        if root.childNode(withName: "htStuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStuGrass(on root: SCNNode) {
        if root.childNode(withName: "htStuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStuStone(on root: SCNNode) {
        if root.childNode(withName: "htStuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStuSoil(on root: SCNNode) {
        if root.childNode(withName: "htStuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStuCloth(on root: SCNNode) {
        if root.childNode(withName: "htStuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStuBase(on root: SCNNode) {
        if root.childNode(withName: "htStuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStuShadow(on root: SCNNode) {
        if root.childNode(withName: "htStuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

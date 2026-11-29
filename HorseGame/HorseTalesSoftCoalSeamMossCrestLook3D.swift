import SceneKit
import UIKit

/// Soft HT SoftCoalSeamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoalSeamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUguBlooms(on: root)
        addUguStems(on: root)
        addUguLeaves(on: root)
        addUguBees(on: root)
        addUguDew(on: root)
        addUguGrass(on: root)
        addUguButterfly(on: root)
        addUguStone(on: root)
        addUguSoil(on: root)
        addUguCloth(on: root)
        addUguBase(on: root)
        addUguShadow(on: root)
        polishSoftCoalSeamMossCrestMaterials(on: root)
    }

    private static func addUguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoalSeamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUguStems(on root: SCNNode) {
        if root.childNode(withName: "htUguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoalSeamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoalSeamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUguBees(on root: SCNNode) {
        if root.childNode(withName: "htUguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoalSeamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUguDew(on root: SCNNode) {
        if root.childNode(withName: "htUguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoalSeamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUguGrass(on root: SCNNode) {
        if root.childNode(withName: "htUguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoalSeamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoalSeamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUguStone(on root: SCNNode) {
        if root.childNode(withName: "htUguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoalSeamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUguSoil(on root: SCNNode) {
        if root.childNode(withName: "htUguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalSeamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUguCloth(on root: SCNNode) {
        if root.childNode(withName: "htUguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalSeamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUguBase(on root: SCNNode) {
        if root.childNode(withName: "htUguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalSeamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUguShadow(on root: SCNNode) {
        if root.childNode(withName: "htUguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUguShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalSeamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoalSeamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

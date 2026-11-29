import SceneKit
import UIKit

/// Soft HT SoftJalapenoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJalapenoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNmmBlooms(on: root)
        addNmmStems(on: root)
        addNmmLeaves(on: root)
        addNmmBees(on: root)
        addNmmDew(on: root)
        addNmmGrass(on: root)
        addNmmButterfly(on: root)
        addNmmStone(on: root)
        addNmmSoil(on: root)
        addNmmCloth(on: root)
        addNmmBase(on: root)
        addNmmShadow(on: root)
        polishSoftJalapenoBloomCrestMaterials(on: root)
    }

    private static func addNmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJalapenoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmmStems(on root: SCNNode) {
        if root.childNode(withName: "htNmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJalapenoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJalapenoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNmmBees(on root: SCNNode) {
        if root.childNode(withName: "htNmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJalapenoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmmDew(on root: SCNNode) {
        if root.childNode(withName: "htNmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJalapenoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htNmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJalapenoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJalapenoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNmmStone(on root: SCNNode) {
        if root.childNode(withName: "htNmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJalapenoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htNmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJalapenoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htNmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJalapenoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmmBase(on root: SCNNode) {
        if root.childNode(withName: "htNmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJalapenoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htNmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNmmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJalapenoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJalapenoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

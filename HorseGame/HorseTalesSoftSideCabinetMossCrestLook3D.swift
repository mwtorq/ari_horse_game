import SceneKit
import UIKit

/// Soft HT SoftSideCabinetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideCabinetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYJBlooms(on: root)
        addCYJStems(on: root)
        addCYJLeaves(on: root)
        addCYJBees(on: root)
        addCYJDew(on: root)
        addCYJGrass(on: root)
        addCYJButterfly(on: root)
        addCYJStone(on: root)
        addCYJSoil(on: root)
        addCYJCloth(on: root)
        addCYJBase(on: root)
        addCYJShadow(on: root)
        polishSoftSideCabinetMossCrestMaterials(on: root)
    }

    private static func addCYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideCabinetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYJStems(on root: SCNNode) {
        if root.childNode(withName: "htCYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideCabinetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideCabinetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYJBees(on root: SCNNode) {
        if root.childNode(withName: "htCYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideCabinetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYJDew(on root: SCNNode) {
        if root.childNode(withName: "htCYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideCabinetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideCabinetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideCabinetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYJStone(on root: SCNNode) {
        if root.childNode(withName: "htCYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideCabinetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideCabinetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideCabinetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYJBase(on root: SCNNode) {
        if root.childNode(withName: "htCYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideCabinetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideCabinetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideCabinetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

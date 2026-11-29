import SceneKit
import UIKit

/// Soft HT SoftHoofDressingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofDressingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIZBlooms(on: root)
        addCIZStems(on: root)
        addCIZLeaves(on: root)
        addCIZBees(on: root)
        addCIZDew(on: root)
        addCIZGrass(on: root)
        addCIZButterfly(on: root)
        addCIZStone(on: root)
        addCIZSoil(on: root)
        addCIZCloth(on: root)
        addCIZBase(on: root)
        addCIZShadow(on: root)
        polishSoftHoofDressingMossCrestMaterials(on: root)
    }

    private static func addCIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofDressingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIZStems(on root: SCNNode) {
        if root.childNode(withName: "htCIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofDressingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofDressingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIZBees(on root: SCNNode) {
        if root.childNode(withName: "htCIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofDressingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIZDew(on root: SCNNode) {
        if root.childNode(withName: "htCIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofDressingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofDressingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofDressingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIZStone(on root: SCNNode) {
        if root.childNode(withName: "htCIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofDressingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofDressingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofDressingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIZBase(on root: SCNNode) {
        if root.childNode(withName: "htCIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofDressingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofDressingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofDressingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

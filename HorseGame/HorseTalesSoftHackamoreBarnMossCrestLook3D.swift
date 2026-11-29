import SceneKit
import UIKit

/// Soft HT SoftHackamoreBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHackamoreBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIIBlooms(on: root)
        addFIIStems(on: root)
        addFIILeaves(on: root)
        addFIIBees(on: root)
        addFIIDew(on: root)
        addFIIGrass(on: root)
        addFIIButterfly(on: root)
        addFIIStone(on: root)
        addFIISoil(on: root)
        addFIICloth(on: root)
        addFIIBase(on: root)
        addFIIShadow(on: root)
        polishSoftHackamoreBarnMossCrestMaterials(on: root)
    }

    private static func addFIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHackamoreBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIIStems(on root: SCNNode) {
        if root.childNode(withName: "htFIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHackamoreBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHackamoreBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIIBees(on root: SCNNode) {
        if root.childNode(withName: "htFIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHackamoreBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIIDew(on root: SCNNode) {
        if root.childNode(withName: "htFIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHackamoreBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHackamoreBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHackamoreBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIIStone(on root: SCNNode) {
        if root.childNode(withName: "htFIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHackamoreBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIISoil(on root: SCNNode) {
        if root.childNode(withName: "htFIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHackamoreBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIICloth(on root: SCNNode) {
        if root.childNode(withName: "htFIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHackamoreBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIIBase(on root: SCNNode) {
        if root.childNode(withName: "htFIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHackamoreBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHackamoreBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHackamoreBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

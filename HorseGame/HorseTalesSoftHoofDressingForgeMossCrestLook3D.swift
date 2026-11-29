import SceneKit
import UIKit

/// Soft HT SoftHoofDressingForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofDressingForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAOBlooms(on: root)
        addFAOStems(on: root)
        addFAOLeaves(on: root)
        addFAOBees(on: root)
        addFAODew(on: root)
        addFAOGrass(on: root)
        addFAOButterfly(on: root)
        addFAOStone(on: root)
        addFAOSoil(on: root)
        addFAOCloth(on: root)
        addFAOBase(on: root)
        addFAOShadow(on: root)
        polishSoftHoofDressingForgeMossCrestMaterials(on: root)
    }

    private static func addFAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofDressingForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAOStems(on root: SCNNode) {
        if root.childNode(withName: "htFAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofDressingForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofDressingForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAOBees(on root: SCNNode) {
        if root.childNode(withName: "htFAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofDressingForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAODew(on root: SCNNode) {
        if root.childNode(withName: "htFAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofDressingForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofDressingForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofDressingForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAOStone(on root: SCNNode) {
        if root.childNode(withName: "htFAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofDressingForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofDressingForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofDressingForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAOBase(on root: SCNNode) {
        if root.childNode(withName: "htFAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofDressingForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofDressingForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofDressingForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

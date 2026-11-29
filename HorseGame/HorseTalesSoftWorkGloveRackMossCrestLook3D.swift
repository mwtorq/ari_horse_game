import SceneKit
import UIKit

/// Soft HT SoftWorkGloveRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkGloveRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTLBlooms(on: root)
        addDTLStems(on: root)
        addDTLLeaves(on: root)
        addDTLBees(on: root)
        addDTLDew(on: root)
        addDTLGrass(on: root)
        addDTLButterfly(on: root)
        addDTLStone(on: root)
        addDTLSoil(on: root)
        addDTLCloth(on: root)
        addDTLBase(on: root)
        addDTLShadow(on: root)
        polishSoftWorkGloveRackMossCrestMaterials(on: root)
    }

    private static func addDTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkGloveRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTLStems(on root: SCNNode) {
        if root.childNode(withName: "htDTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkGloveRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkGloveRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTLBees(on root: SCNNode) {
        if root.childNode(withName: "htDTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkGloveRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTLDew(on root: SCNNode) {
        if root.childNode(withName: "htDTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkGloveRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkGloveRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkGloveRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTLStone(on root: SCNNode) {
        if root.childNode(withName: "htDTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkGloveRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWorkGloveRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWorkGloveRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTLBase(on root: SCNNode) {
        if root.childNode(withName: "htDTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWorkGloveRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWorkGloveRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkGloveRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftAntiphlogistineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntiphlogistineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDXBlooms(on: root)
        addFDXStems(on: root)
        addFDXLeaves(on: root)
        addFDXBees(on: root)
        addFDXDew(on: root)
        addFDXGrass(on: root)
        addFDXButterfly(on: root)
        addFDXStone(on: root)
        addFDXSoil(on: root)
        addFDXCloth(on: root)
        addFDXBase(on: root)
        addFDXShadow(on: root)
        polishSoftAntiphlogistineMossCrestMaterials(on: root)
    }

    private static func addFDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntiphlogistineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDXStems(on root: SCNNode) {
        if root.childNode(withName: "htFDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntiphlogistineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntiphlogistineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDXBees(on root: SCNNode) {
        if root.childNode(withName: "htFDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntiphlogistineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDXDew(on root: SCNNode) {
        if root.childNode(withName: "htFDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntiphlogistineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntiphlogistineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntiphlogistineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDXStone(on root: SCNNode) {
        if root.childNode(withName: "htFDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntiphlogistineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntiphlogistineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntiphlogistineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDXBase(on root: SCNNode) {
        if root.childNode(withName: "htFDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntiphlogistineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAntiphlogistineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntiphlogistineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

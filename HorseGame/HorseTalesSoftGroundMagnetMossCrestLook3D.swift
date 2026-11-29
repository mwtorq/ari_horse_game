import SceneKit
import UIKit

/// Soft HT SoftGroundMagnetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundMagnetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUXBlooms(on: root)
        addEUXStems(on: root)
        addEUXLeaves(on: root)
        addEUXBees(on: root)
        addEUXDew(on: root)
        addEUXGrass(on: root)
        addEUXButterfly(on: root)
        addEUXStone(on: root)
        addEUXSoil(on: root)
        addEUXCloth(on: root)
        addEUXBase(on: root)
        addEUXShadow(on: root)
        polishSoftGroundMagnetMossCrestMaterials(on: root)
    }

    private static func addEUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundMagnetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUXStems(on root: SCNNode) {
        if root.childNode(withName: "htEUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundMagnetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundMagnetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUXBees(on root: SCNNode) {
        if root.childNode(withName: "htEUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundMagnetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUXDew(on root: SCNNode) {
        if root.childNode(withName: "htEUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundMagnetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundMagnetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundMagnetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUXStone(on root: SCNNode) {
        if root.childNode(withName: "htEUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundMagnetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundMagnetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundMagnetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUXBase(on root: SCNNode) {
        if root.childNode(withName: "htEUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundMagnetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGroundMagnetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundMagnetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftEchinaceaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addEclBlooms(on: root)
        addEclStems(on: root)
        addEclLeaves(on: root)
        addEclBees(on: root)
        addEclDew(on: root)
        addEclGrass(on: root)
        addEclButterfly(on: root)
        addEclStone(on: root)
        addEclSoil(on: root)
        addEclCloth(on: root)
        addEclBase(on: root)
        addEclShadow(on: root)
        polishSoftEchinaceaLeafMaterials(on: root)
    }

    private static func addEclBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEclBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEclStems(on root: SCNNode) {
        if root.childNode(withName: "htEclStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEclLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEclLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEclBees(on root: SCNNode) {
        if root.childNode(withName: "htEclBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEclDew(on root: SCNNode) {
        if root.childNode(withName: "htEclDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEclGrass(on root: SCNNode) {
        if root.childNode(withName: "htEclGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEclButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEclButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEclStone(on root: SCNNode) {
        if root.childNode(withName: "htEclStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEclSoil(on root: SCNNode) {
        if root.childNode(withName: "htEclSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEclCloth(on root: SCNNode) {
        if root.childNode(withName: "htEclCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEclBase(on root: SCNNode) {
        if root.childNode(withName: "htEclBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEclShadow(on root: SCNNode) {
        if root.childNode(withName: "htEclShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEclShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

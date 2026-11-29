import SceneKit
import UIKit

/// Soft HT SoftCanadaThistleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanadaThistleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCtlBlooms(on: root)
        addCtlStems(on: root)
        addCtlLeaves(on: root)
        addCtlBees(on: root)
        addCtlDew(on: root)
        addCtlGrass(on: root)
        addCtlButterfly(on: root)
        addCtlStone(on: root)
        addCtlSoil(on: root)
        addCtlCloth(on: root)
        addCtlBase(on: root)
        addCtlShadow(on: root)
        polishSoftCanadaThistleLeafMaterials(on: root)
    }

    private static func addCtlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanadaThistleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtlStems(on root: SCNNode) {
        if root.childNode(withName: "htCtlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanadaThistleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanadaThistleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtlBees(on root: SCNNode) {
        if root.childNode(withName: "htCtlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanadaThistleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtlDew(on root: SCNNode) {
        if root.childNode(withName: "htCtlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanadaThistleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanadaThistleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanadaThistleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtlStone(on root: SCNNode) {
        if root.childNode(withName: "htCtlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanadaThistleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtlBase(on root: SCNNode) {
        if root.childNode(withName: "htCtlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanadaThistleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

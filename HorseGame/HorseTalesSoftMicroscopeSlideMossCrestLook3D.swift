import SceneKit
import UIKit

/// Soft HT SoftMicroscopeSlideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMicroscopeSlideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLIBlooms(on: root)
        addCLIStems(on: root)
        addCLILeaves(on: root)
        addCLIBees(on: root)
        addCLIDew(on: root)
        addCLIGrass(on: root)
        addCLIButterfly(on: root)
        addCLIStone(on: root)
        addCLISoil(on: root)
        addCLICloth(on: root)
        addCLIBase(on: root)
        addCLIShadow(on: root)
        polishSoftMicroscopeSlideMossCrestMaterials(on: root)
    }

    private static func addCLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMicroscopeSlideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLIStems(on root: SCNNode) {
        if root.childNode(withName: "htCLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMicroscopeSlideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMicroscopeSlideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLIBees(on root: SCNNode) {
        if root.childNode(withName: "htCLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMicroscopeSlideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLIDew(on root: SCNNode) {
        if root.childNode(withName: "htCLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMicroscopeSlideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMicroscopeSlideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMicroscopeSlideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLIStone(on root: SCNNode) {
        if root.childNode(withName: "htCLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMicroscopeSlideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLISoil(on root: SCNNode) {
        if root.childNode(withName: "htCLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMicroscopeSlideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLICloth(on root: SCNNode) {
        if root.childNode(withName: "htCLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMicroscopeSlideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLIBase(on root: SCNNode) {
        if root.childNode(withName: "htCLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMicroscopeSlideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMicroscopeSlideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMicroscopeSlideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftMelilotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMelilotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAIBlooms(on: root)
        addAAIStems(on: root)
        addAAILeaves(on: root)
        addAAIBees(on: root)
        addAAIDew(on: root)
        addAAIGrass(on: root)
        addAAIButterfly(on: root)
        addAAIStone(on: root)
        addAAISoil(on: root)
        addAAICloth(on: root)
        addAAIBase(on: root)
        addAAIShadow(on: root)
        polishSoftMelilotMossCrestMaterials(on: root)
    }

    private static func addAAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMelilotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAIStems(on root: SCNNode) {
        if root.childNode(withName: "htAAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMelilotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMelilotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAIBees(on root: SCNNode) {
        if root.childNode(withName: "htAAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMelilotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAIDew(on root: SCNNode) {
        if root.childNode(withName: "htAAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMelilotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMelilotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMelilotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAIStone(on root: SCNNode) {
        if root.childNode(withName: "htAAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMelilotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAISoil(on root: SCNNode) {
        if root.childNode(withName: "htAAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelilotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAICloth(on root: SCNNode) {
        if root.childNode(withName: "htAAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelilotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAIBase(on root: SCNNode) {
        if root.childNode(withName: "htAAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelilotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelilotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMelilotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

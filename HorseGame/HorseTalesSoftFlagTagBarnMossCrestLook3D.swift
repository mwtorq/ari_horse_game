import SceneKit
import UIKit

/// Soft HT SoftFlagTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWSBlooms(on: root)
        addIWSStems(on: root)
        addIWSLeaves(on: root)
        addIWSBees(on: root)
        addIWSDew(on: root)
        addIWSGrass(on: root)
        addIWSButterfly(on: root)
        addIWSStone(on: root)
        addIWSSoil(on: root)
        addIWSCloth(on: root)
        addIWSBase(on: root)
        addIWSShadow(on: root)
        polishSoftFlagTagBarnMossCrestMaterials(on: root)
    }

    private static func addIWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWSStems(on root: SCNNode) {
        if root.childNode(withName: "htIWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWSBees(on root: SCNNode) {
        if root.childNode(withName: "htIWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWSDew(on root: SCNNode) {
        if root.childNode(withName: "htIWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWSStone(on root: SCNNode) {
        if root.childNode(withName: "htIWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWSBase(on root: SCNNode) {
        if root.childNode(withName: "htIWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlagTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

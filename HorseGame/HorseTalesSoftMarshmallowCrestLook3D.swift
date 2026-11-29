import SceneKit
import UIKit

/// Soft HT SoftMarshmallowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshmallowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMshBlooms(on: root)
        addMshStems(on: root)
        addMshLeaves(on: root)
        addMshBees(on: root)
        addMshDew(on: root)
        addMshGrass(on: root)
        addMshButterfly(on: root)
        addMshStone(on: root)
        addMshSoil(on: root)
        addMshCloth(on: root)
        addMshBase(on: root)
        addMshShadow(on: root)
        polishSoftMarshmallowCrestMaterials(on: root)
    }

    private static func addMshBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMshBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshmallowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMshStems(on root: SCNNode) {
        if root.childNode(withName: "htMshStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshmallowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMshLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMshLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshmallowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMshBees(on root: SCNNode) {
        if root.childNode(withName: "htMshBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshmallowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMshDew(on root: SCNNode) {
        if root.childNode(withName: "htMshDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshmallowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMshGrass(on root: SCNNode) {
        if root.childNode(withName: "htMshGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshmallowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMshButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMshButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshmallowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMshStone(on root: SCNNode) {
        if root.childNode(withName: "htMshStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshmallowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMshSoil(on root: SCNNode) {
        if root.childNode(withName: "htMshSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshmallowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMshCloth(on root: SCNNode) {
        if root.childNode(withName: "htMshCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshmallowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMshBase(on root: SCNNode) {
        if root.childNode(withName: "htMshBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshmallowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMshShadow(on root: SCNNode) {
        if root.childNode(withName: "htMshShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMshShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshmallowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshmallowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
